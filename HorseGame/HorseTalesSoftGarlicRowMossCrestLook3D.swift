import SceneKit
import UIKit

/// Soft HT SoftGarlicRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGarlicRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHPBlooms(on: root)
        addAHPStems(on: root)
        addAHPLeaves(on: root)
        addAHPBees(on: root)
        addAHPDew(on: root)
        addAHPGrass(on: root)
        addAHPButterfly(on: root)
        addAHPStone(on: root)
        addAHPSoil(on: root)
        addAHPCloth(on: root)
        addAHPBase(on: root)
        addAHPShadow(on: root)
        polishSoftGarlicRowMossCrestMaterials(on: root)
    }

    private static func addAHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGarlicRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHPStems(on root: SCNNode) {
        if root.childNode(withName: "htAHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGarlicRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGarlicRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHPBees(on root: SCNNode) {
        if root.childNode(withName: "htAHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGarlicRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHPDew(on root: SCNNode) {
        if root.childNode(withName: "htAHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGarlicRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGarlicRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGarlicRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHPStone(on root: SCNNode) {
        if root.childNode(withName: "htAHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGarlicRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGarlicRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGarlicRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHPBase(on root: SCNNode) {
        if root.childNode(withName: "htAHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGarlicRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGarlicRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGarlicRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
