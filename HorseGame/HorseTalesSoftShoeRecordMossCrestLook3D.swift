import SceneKit
import UIKit

/// Soft HT SoftShoeRecordMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeRecordMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEABlooms(on: root)
        addBEAStems(on: root)
        addBEALeaves(on: root)
        addBEABees(on: root)
        addBEADew(on: root)
        addBEAGrass(on: root)
        addBEAButterfly(on: root)
        addBEAStone(on: root)
        addBEASoil(on: root)
        addBEACloth(on: root)
        addBEABase(on: root)
        addBEAShadow(on: root)
        polishSoftShoeRecordMossCrestMaterials(on: root)
    }

    private static func addBEABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeRecordMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEAStems(on root: SCNNode) {
        if root.childNode(withName: "htBEAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeRecordMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeRecordMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEABees(on root: SCNNode) {
        if root.childNode(withName: "htBEABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeRecordMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEADew(on root: SCNNode) {
        if root.childNode(withName: "htBEADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeRecordMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeRecordMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeRecordMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEAStone(on root: SCNNode) {
        if root.childNode(withName: "htBEAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeRecordMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEASoil(on root: SCNNode) {
        if root.childNode(withName: "htBEASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeRecordMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEACloth(on root: SCNNode) {
        if root.childNode(withName: "htBEACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeRecordMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEABase(on root: SCNNode) {
        if root.childNode(withName: "htBEABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeRecordMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShoeRecordMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeRecordMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
