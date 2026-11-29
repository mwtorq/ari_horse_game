import SceneKit
import UIKit

/// Soft HT SoftFaceShieldClearMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceShieldClearMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXMBlooms(on: root)
        addCXMStems(on: root)
        addCXMLeaves(on: root)
        addCXMBees(on: root)
        addCXMDew(on: root)
        addCXMGrass(on: root)
        addCXMButterfly(on: root)
        addCXMStone(on: root)
        addCXMSoil(on: root)
        addCXMCloth(on: root)
        addCXMBase(on: root)
        addCXMShadow(on: root)
        polishSoftFaceShieldClearMossCrestMaterials(on: root)
    }

    private static func addCXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceShieldClearMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXMStems(on root: SCNNode) {
        if root.childNode(withName: "htCXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceShieldClearMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceShieldClearMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXMBees(on root: SCNNode) {
        if root.childNode(withName: "htCXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceShieldClearMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXMDew(on root: SCNNode) {
        if root.childNode(withName: "htCXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceShieldClearMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceShieldClearMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceShieldClearMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXMStone(on root: SCNNode) {
        if root.childNode(withName: "htCXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceShieldClearMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceShieldClearMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceShieldClearMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXMBase(on root: SCNNode) {
        if root.childNode(withName: "htCXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceShieldClearMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFaceShieldClearMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceShieldClearMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
