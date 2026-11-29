import SceneKit
import UIKit

/// Soft HT SoftGasDiffuserMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGasDiffuserMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIQBlooms(on: root)
        addEIQStems(on: root)
        addEIQLeaves(on: root)
        addEIQBees(on: root)
        addEIQDew(on: root)
        addEIQGrass(on: root)
        addEIQButterfly(on: root)
        addEIQStone(on: root)
        addEIQSoil(on: root)
        addEIQCloth(on: root)
        addEIQBase(on: root)
        addEIQShadow(on: root)
        polishSoftGasDiffuserMossCrestMaterials(on: root)
    }

    private static func addEIQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGasDiffuserMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIQStems(on root: SCNNode) {
        if root.childNode(withName: "htEIQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGasDiffuserMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGasDiffuserMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIQBees(on root: SCNNode) {
        if root.childNode(withName: "htEIQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGasDiffuserMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIQDew(on root: SCNNode) {
        if root.childNode(withName: "htEIQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGasDiffuserMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGasDiffuserMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGasDiffuserMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIQStone(on root: SCNNode) {
        if root.childNode(withName: "htEIQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGasDiffuserMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGasDiffuserMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGasDiffuserMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIQBase(on root: SCNNode) {
        if root.childNode(withName: "htEIQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGasDiffuserMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGasDiffuserMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGasDiffuserMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
