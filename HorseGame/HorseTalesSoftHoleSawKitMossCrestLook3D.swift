import SceneKit
import UIKit

/// Soft HT SoftHoleSawKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoleSawKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEENBlooms(on: root)
        addEENStems(on: root)
        addEENLeaves(on: root)
        addEENBees(on: root)
        addEENDew(on: root)
        addEENGrass(on: root)
        addEENButterfly(on: root)
        addEENStone(on: root)
        addEENSoil(on: root)
        addEENCloth(on: root)
        addEENBase(on: root)
        addEENShadow(on: root)
        polishSoftHoleSawKitMossCrestMaterials(on: root)
    }

    private static func addEENBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEENBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoleSawKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEENStems(on root: SCNNode) {
        if root.childNode(withName: "htEENStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoleSawKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEENLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEENLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoleSawKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEENBees(on root: SCNNode) {
        if root.childNode(withName: "htEENBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoleSawKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEENDew(on root: SCNNode) {
        if root.childNode(withName: "htEENDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoleSawKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEENGrass(on root: SCNNode) {
        if root.childNode(withName: "htEENGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoleSawKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEENButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEENButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoleSawKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEENStone(on root: SCNNode) {
        if root.childNode(withName: "htEENStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoleSawKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEENSoil(on root: SCNNode) {
        if root.childNode(withName: "htEENSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoleSawKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEENCloth(on root: SCNNode) {
        if root.childNode(withName: "htEENCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoleSawKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEENBase(on root: SCNNode) {
        if root.childNode(withName: "htEENBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoleSawKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEENShadow(on root: SCNNode) {
        if root.childNode(withName: "htEENShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEENShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoleSawKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoleSawKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
