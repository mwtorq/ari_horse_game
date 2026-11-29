import SceneKit
import UIKit

/// Soft HT SoftPoorwillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoorwillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKTBlooms(on: root)
        addBKTStems(on: root)
        addBKTLeaves(on: root)
        addBKTBees(on: root)
        addBKTDew(on: root)
        addBKTGrass(on: root)
        addBKTButterfly(on: root)
        addBKTStone(on: root)
        addBKTSoil(on: root)
        addBKTCloth(on: root)
        addBKTBase(on: root)
        addBKTShadow(on: root)
        polishSoftPoorwillMossCrestMaterials(on: root)
    }

    private static func addBKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoorwillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKTStems(on root: SCNNode) {
        if root.childNode(withName: "htBKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoorwillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoorwillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKTBees(on root: SCNNode) {
        if root.childNode(withName: "htBKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoorwillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKTDew(on root: SCNNode) {
        if root.childNode(withName: "htBKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoorwillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoorwillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoorwillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKTStone(on root: SCNNode) {
        if root.childNode(withName: "htBKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoorwillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoorwillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoorwillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKTBase(on root: SCNNode) {
        if root.childNode(withName: "htBKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoorwillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPoorwillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoorwillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
