import SceneKit
import UIKit

/// Soft HT SoftHermitCrabMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHermitCrabMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEejBlooms(on: root)
        addEejStems(on: root)
        addEejLeaves(on: root)
        addEejBees(on: root)
        addEejDew(on: root)
        addEejGrass(on: root)
        addEejButterfly(on: root)
        addEejStone(on: root)
        addEejSoil(on: root)
        addEejCloth(on: root)
        addEejBase(on: root)
        addEejShadow(on: root)
        polishSoftHermitCrabMossCrestMaterials(on: root)
    }

    private static func addEejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHermitCrabMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEejStems(on root: SCNNode) {
        if root.childNode(withName: "htEejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHermitCrabMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHermitCrabMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEejBees(on root: SCNNode) {
        if root.childNode(withName: "htEejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHermitCrabMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEejDew(on root: SCNNode) {
        if root.childNode(withName: "htEejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHermitCrabMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEejGrass(on root: SCNNode) {
        if root.childNode(withName: "htEejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHermitCrabMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHermitCrabMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEejStone(on root: SCNNode) {
        if root.childNode(withName: "htEejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHermitCrabMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEejSoil(on root: SCNNode) {
        if root.childNode(withName: "htEejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHermitCrabMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEejCloth(on root: SCNNode) {
        if root.childNode(withName: "htEejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHermitCrabMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEejBase(on root: SCNNode) {
        if root.childNode(withName: "htEejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHermitCrabMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEejShadow(on root: SCNNode) {
        if root.childNode(withName: "htEejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEejShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHermitCrabMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHermitCrabMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
