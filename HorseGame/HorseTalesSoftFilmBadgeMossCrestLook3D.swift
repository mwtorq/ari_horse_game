import SceneKit
import UIKit

/// Soft HT SoftFilmBadgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFilmBadgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMCBlooms(on: root)
        addCMCStems(on: root)
        addCMCLeaves(on: root)
        addCMCBees(on: root)
        addCMCDew(on: root)
        addCMCGrass(on: root)
        addCMCButterfly(on: root)
        addCMCStone(on: root)
        addCMCSoil(on: root)
        addCMCCloth(on: root)
        addCMCBase(on: root)
        addCMCShadow(on: root)
        polishSoftFilmBadgeMossCrestMaterials(on: root)
    }

    private static func addCMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFilmBadgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMCStems(on root: SCNNode) {
        if root.childNode(withName: "htCMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFilmBadgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFilmBadgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMCBees(on root: SCNNode) {
        if root.childNode(withName: "htCMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFilmBadgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMCDew(on root: SCNNode) {
        if root.childNode(withName: "htCMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFilmBadgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFilmBadgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFilmBadgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMCStone(on root: SCNNode) {
        if root.childNode(withName: "htCMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFilmBadgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilmBadgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilmBadgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMCBase(on root: SCNNode) {
        if root.childNode(withName: "htCMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilmBadgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFilmBadgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFilmBadgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
