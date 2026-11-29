import SceneKit
import UIKit

/// Soft HT SoftBasswoodBractMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBasswoodBractMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBckBlooms(on: root)
        addBckStems(on: root)
        addBckLeaves(on: root)
        addBckBees(on: root)
        addBckDew(on: root)
        addBckGrass(on: root)
        addBckButterfly(on: root)
        addBckStone(on: root)
        addBckSoil(on: root)
        addBckCloth(on: root)
        addBckBase(on: root)
        addBckShadow(on: root)
        polishSoftBasswoodBractMossCrestMaterials(on: root)
    }

    private static func addBckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBasswoodBractMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBckStems(on root: SCNNode) {
        if root.childNode(withName: "htBckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBasswoodBractMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBasswoodBractMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBckBees(on root: SCNNode) {
        if root.childNode(withName: "htBckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBasswoodBractMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBckDew(on root: SCNNode) {
        if root.childNode(withName: "htBckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBasswoodBractMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBckGrass(on root: SCNNode) {
        if root.childNode(withName: "htBckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBasswoodBractMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBasswoodBractMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBckStone(on root: SCNNode) {
        if root.childNode(withName: "htBckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBasswoodBractMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBckSoil(on root: SCNNode) {
        if root.childNode(withName: "htBckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBasswoodBractMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBckCloth(on root: SCNNode) {
        if root.childNode(withName: "htBckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBasswoodBractMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBckBase(on root: SCNNode) {
        if root.childNode(withName: "htBckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBasswoodBractMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBckShadow(on root: SCNNode) {
        if root.childNode(withName: "htBckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBckShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBasswoodBractMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBasswoodBractMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
