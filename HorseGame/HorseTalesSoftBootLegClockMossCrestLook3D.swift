import SceneKit
import UIKit

/// Soft HT SoftBootLegClockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegClockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTVBlooms(on: root)
        addHTVStems(on: root)
        addHTVLeaves(on: root)
        addHTVBees(on: root)
        addHTVDew(on: root)
        addHTVGrass(on: root)
        addHTVButterfly(on: root)
        addHTVStone(on: root)
        addHTVSoil(on: root)
        addHTVCloth(on: root)
        addHTVBase(on: root)
        addHTVShadow(on: root)
        polishSoftBootLegClockMossCrestMaterials(on: root)
    }

    private static func addHTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegClockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTVStems(on root: SCNNode) {
        if root.childNode(withName: "htHTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegClockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegClockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTVBees(on root: SCNNode) {
        if root.childNode(withName: "htHTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegClockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTVDew(on root: SCNNode) {
        if root.childNode(withName: "htHTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegClockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegClockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegClockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTVStone(on root: SCNNode) {
        if root.childNode(withName: "htHTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegClockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegClockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegClockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTVBase(on root: SCNNode) {
        if root.childNode(withName: "htHTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegClockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegClockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegClockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
