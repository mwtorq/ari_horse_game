import SceneKit
import UIKit

/// Soft HT SoftBlazingStarCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingStarCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBscBlooms(on: root)
        addBscStems(on: root)
        addBscLeaves(on: root)
        addBscBees(on: root)
        addBscDew(on: root)
        addBscGrass(on: root)
        addBscButterfly(on: root)
        addBscStone(on: root)
        addBscSoil(on: root)
        addBscCloth(on: root)
        addBscBase(on: root)
        addBscShadow(on: root)
        polishSoftBlazingStarCrestMaterials(on: root)
    }

    private static func addBscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingStarCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBscStems(on root: SCNNode) {
        if root.childNode(withName: "htBscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingStarCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingStarCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBscBees(on root: SCNNode) {
        if root.childNode(withName: "htBscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingStarCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBscDew(on root: SCNNode) {
        if root.childNode(withName: "htBscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingStarCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBscGrass(on root: SCNNode) {
        if root.childNode(withName: "htBscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingStarCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingStarCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBscStone(on root: SCNNode) {
        if root.childNode(withName: "htBscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingStarCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBscSoil(on root: SCNNode) {
        if root.childNode(withName: "htBscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBscCloth(on root: SCNNode) {
        if root.childNode(withName: "htBscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBscBase(on root: SCNNode) {
        if root.childNode(withName: "htBscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBscShadow(on root: SCNNode) {
        if root.childNode(withName: "htBscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBscShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingStarCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
