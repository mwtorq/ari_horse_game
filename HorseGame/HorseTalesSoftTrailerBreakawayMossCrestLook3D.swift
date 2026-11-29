import SceneKit
import UIKit

/// Soft HT SoftTrailerBreakawayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerBreakawayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUZBlooms(on: root)
        addFUZStems(on: root)
        addFUZLeaves(on: root)
        addFUZBees(on: root)
        addFUZDew(on: root)
        addFUZGrass(on: root)
        addFUZButterfly(on: root)
        addFUZStone(on: root)
        addFUZSoil(on: root)
        addFUZCloth(on: root)
        addFUZBase(on: root)
        addFUZShadow(on: root)
        polishSoftTrailerBreakawayMossCrestMaterials(on: root)
    }

    private static func addFUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerBreakawayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUZStems(on root: SCNNode) {
        if root.childNode(withName: "htFUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerBreakawayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerBreakawayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUZBees(on root: SCNNode) {
        if root.childNode(withName: "htFUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerBreakawayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUZDew(on root: SCNNode) {
        if root.childNode(withName: "htFUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerBreakawayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerBreakawayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerBreakawayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUZStone(on root: SCNNode) {
        if root.childNode(withName: "htFUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerBreakawayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerBreakawayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerBreakawayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUZBase(on root: SCNNode) {
        if root.childNode(withName: "htFUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerBreakawayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerBreakawayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerBreakawayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
