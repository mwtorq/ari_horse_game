import SceneKit
import UIKit

/// Soft HT SoftGirthEnglishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthEnglishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJNBlooms(on: root)
        addFJNStems(on: root)
        addFJNLeaves(on: root)
        addFJNBees(on: root)
        addFJNDew(on: root)
        addFJNGrass(on: root)
        addFJNButterfly(on: root)
        addFJNStone(on: root)
        addFJNSoil(on: root)
        addFJNCloth(on: root)
        addFJNBase(on: root)
        addFJNShadow(on: root)
        polishSoftGirthEnglishMossCrestMaterials(on: root)
    }

    private static func addFJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthEnglishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJNStems(on root: SCNNode) {
        if root.childNode(withName: "htFJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthEnglishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthEnglishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJNBees(on root: SCNNode) {
        if root.childNode(withName: "htFJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthEnglishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJNDew(on root: SCNNode) {
        if root.childNode(withName: "htFJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthEnglishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthEnglishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthEnglishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJNStone(on root: SCNNode) {
        if root.childNode(withName: "htFJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthEnglishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthEnglishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthEnglishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJNBase(on root: SCNNode) {
        if root.childNode(withName: "htFJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthEnglishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGirthEnglishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthEnglishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
