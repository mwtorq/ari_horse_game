import SceneKit
import UIKit

/// Soft HT SoftBitClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZZBlooms(on: root)
        addHZZStems(on: root)
        addHZZLeaves(on: root)
        addHZZBees(on: root)
        addHZZDew(on: root)
        addHZZGrass(on: root)
        addHZZButterfly(on: root)
        addHZZStone(on: root)
        addHZZSoil(on: root)
        addHZZCloth(on: root)
        addHZZBase(on: root)
        addHZZShadow(on: root)
        polishSoftBitClockBarnMossCrestMaterials(on: root)
    }

    private static func addHZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZZStems(on root: SCNNode) {
        if root.childNode(withName: "htHZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZZBees(on root: SCNNode) {
        if root.childNode(withName: "htHZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZZDew(on root: SCNNode) {
        if root.childNode(withName: "htHZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZZStone(on root: SCNNode) {
        if root.childNode(withName: "htHZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZZBase(on root: SCNNode) {
        if root.childNode(withName: "htHZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBitClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
