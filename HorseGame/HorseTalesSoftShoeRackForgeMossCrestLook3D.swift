import SceneKit
import UIKit

/// Soft HT SoftShoeRackForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeRackForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZLBlooms(on: root)
        addEZLStems(on: root)
        addEZLLeaves(on: root)
        addEZLBees(on: root)
        addEZLDew(on: root)
        addEZLGrass(on: root)
        addEZLButterfly(on: root)
        addEZLStone(on: root)
        addEZLSoil(on: root)
        addEZLCloth(on: root)
        addEZLBase(on: root)
        addEZLShadow(on: root)
        polishSoftShoeRackForgeMossCrestMaterials(on: root)
    }

    private static func addEZLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeRackForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZLStems(on root: SCNNode) {
        if root.childNode(withName: "htEZLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeRackForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeRackForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZLBees(on root: SCNNode) {
        if root.childNode(withName: "htEZLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeRackForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZLDew(on root: SCNNode) {
        if root.childNode(withName: "htEZLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeRackForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeRackForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeRackForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZLStone(on root: SCNNode) {
        if root.childNode(withName: "htEZLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeRackForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShoeRackForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShoeRackForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZLBase(on root: SCNNode) {
        if root.childNode(withName: "htEZLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShoeRackForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShoeRackForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeRackForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
