import SceneKit
import UIKit

/// Soft HT SoftSilverClothTackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilverClothTackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFJBlooms(on: root)
        addFFJStems(on: root)
        addFFJLeaves(on: root)
        addFFJBees(on: root)
        addFFJDew(on: root)
        addFFJGrass(on: root)
        addFFJButterfly(on: root)
        addFFJStone(on: root)
        addFFJSoil(on: root)
        addFFJCloth(on: root)
        addFFJBase(on: root)
        addFFJShadow(on: root)
        polishSoftSilverClothTackMossCrestMaterials(on: root)
    }

    private static func addFFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilverClothTackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFJStems(on root: SCNNode) {
        if root.childNode(withName: "htFFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilverClothTackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilverClothTackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFJBees(on root: SCNNode) {
        if root.childNode(withName: "htFFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilverClothTackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFJDew(on root: SCNNode) {
        if root.childNode(withName: "htFFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilverClothTackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilverClothTackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilverClothTackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFJStone(on root: SCNNode) {
        if root.childNode(withName: "htFFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilverClothTackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilverClothTackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilverClothTackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFJBase(on root: SCNNode) {
        if root.childNode(withName: "htFFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilverClothTackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSilverClothTackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilverClothTackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
