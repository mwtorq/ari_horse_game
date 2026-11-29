import SceneKit
import UIKit

/// Soft HT SoftBandBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMCBlooms(on: root)
        addKMCStems(on: root)
        addKMCLeaves(on: root)
        addKMCBees(on: root)
        addKMCDew(on: root)
        addKMCGrass(on: root)
        addKMCButterfly(on: root)
        addKMCStone(on: root)
        addKMCSoil(on: root)
        addKMCCloth(on: root)
        addKMCBase(on: root)
        addKMCShadow(on: root)
        polishSoftBandBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addKMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMCStems(on root: SCNNode) {
        if root.childNode(withName: "htKMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMCBees(on root: SCNNode) {
        if root.childNode(withName: "htKMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMCDew(on root: SCNNode) {
        if root.childNode(withName: "htKMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMCStone(on root: SCNNode) {
        if root.childNode(withName: "htKMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMCBase(on root: SCNNode) {
        if root.childNode(withName: "htKMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBandBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
