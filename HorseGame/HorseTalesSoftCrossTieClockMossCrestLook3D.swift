import SceneKit
import UIKit

/// Soft HT SoftCrossTieClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDVBlooms(on: root)
        addHDVStems(on: root)
        addHDVLeaves(on: root)
        addHDVBees(on: root)
        addHDVDew(on: root)
        addHDVGrass(on: root)
        addHDVButterfly(on: root)
        addHDVStone(on: root)
        addHDVSoil(on: root)
        addHDVCloth(on: root)
        addHDVBase(on: root)
        addHDVShadow(on: root)
        polishSoftCrossTieClockMossCrestMaterials(on: root)
    }

    private static func addHDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDVStems(on root: SCNNode) {
        if root.childNode(withName: "htHDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDVBees(on root: SCNNode) {
        if root.childNode(withName: "htHDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDVDew(on root: SCNNode) {
        if root.childNode(withName: "htHDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDVStone(on root: SCNNode) {
        if root.childNode(withName: "htHDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDVBase(on root: SCNNode) {
        if root.childNode(withName: "htHDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrossTieClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
