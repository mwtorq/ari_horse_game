import SceneKit
import UIKit

/// Soft HT SoftCloverleafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloverleafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZKBlooms(on: root)
        addAZKStems(on: root)
        addAZKLeaves(on: root)
        addAZKBees(on: root)
        addAZKDew(on: root)
        addAZKGrass(on: root)
        addAZKButterfly(on: root)
        addAZKStone(on: root)
        addAZKSoil(on: root)
        addAZKCloth(on: root)
        addAZKBase(on: root)
        addAZKShadow(on: root)
        polishSoftCloverleafMossCrestMaterials(on: root)
    }

    private static func addAZKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloverleafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZKStems(on root: SCNNode) {
        if root.childNode(withName: "htAZKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloverleafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloverleafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZKBees(on root: SCNNode) {
        if root.childNode(withName: "htAZKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloverleafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZKDew(on root: SCNNode) {
        if root.childNode(withName: "htAZKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloverleafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZKGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloverleafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloverleafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZKStone(on root: SCNNode) {
        if root.childNode(withName: "htAZKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloverleafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZKSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCloverleafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZKCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCloverleafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZKBase(on root: SCNNode) {
        if root.childNode(withName: "htAZKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCloverleafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZKShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCloverleafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloverleafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
