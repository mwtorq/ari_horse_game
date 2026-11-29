import SceneKit
import UIKit

/// Soft HT SoftFaceShieldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFaceShieldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLQBlooms(on: root)
        addCLQStems(on: root)
        addCLQLeaves(on: root)
        addCLQBees(on: root)
        addCLQDew(on: root)
        addCLQGrass(on: root)
        addCLQButterfly(on: root)
        addCLQStone(on: root)
        addCLQSoil(on: root)
        addCLQCloth(on: root)
        addCLQBase(on: root)
        addCLQShadow(on: root)
        polishSoftFaceShieldMossCrestMaterials(on: root)
    }

    private static func addCLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFaceShieldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLQStems(on root: SCNNode) {
        if root.childNode(withName: "htCLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFaceShieldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFaceShieldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLQBees(on root: SCNNode) {
        if root.childNode(withName: "htCLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFaceShieldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLQDew(on root: SCNNode) {
        if root.childNode(withName: "htCLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFaceShieldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFaceShieldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFaceShieldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLQStone(on root: SCNNode) {
        if root.childNode(withName: "htCLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFaceShieldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFaceShieldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFaceShieldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLQBase(on root: SCNNode) {
        if root.childNode(withName: "htCLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFaceShieldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLQShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFaceShieldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFaceShieldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
