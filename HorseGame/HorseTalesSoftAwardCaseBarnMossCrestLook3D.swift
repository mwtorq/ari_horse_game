import SceneKit
import UIKit

/// Soft HT SoftAwardCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJASBlooms(on: root)
        addJASStems(on: root)
        addJASLeaves(on: root)
        addJASBees(on: root)
        addJASDew(on: root)
        addJASGrass(on: root)
        addJASButterfly(on: root)
        addJASStone(on: root)
        addJASSoil(on: root)
        addJASCloth(on: root)
        addJASBase(on: root)
        addJASShadow(on: root)
        polishSoftAwardCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJASStems(on root: SCNNode) {
        if root.childNode(withName: "htJASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJASBees(on root: SCNNode) {
        if root.childNode(withName: "htJASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJASDew(on root: SCNNode) {
        if root.childNode(withName: "htJASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJASGrass(on root: SCNNode) {
        if root.childNode(withName: "htJASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJASStone(on root: SCNNode) {
        if root.childNode(withName: "htJASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJASSoil(on root: SCNNode) {
        if root.childNode(withName: "htJASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJASCloth(on root: SCNNode) {
        if root.childNode(withName: "htJASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJASBase(on root: SCNNode) {
        if root.childNode(withName: "htJASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJASShadow(on root: SCNNode) {
        if root.childNode(withName: "htJASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJASShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAwardCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
