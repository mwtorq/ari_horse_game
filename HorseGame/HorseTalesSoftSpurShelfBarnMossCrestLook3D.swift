import SceneKit
import UIKit

/// Soft HT SoftSpurShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBZBlooms(on: root)
        addIBZStems(on: root)
        addIBZLeaves(on: root)
        addIBZBees(on: root)
        addIBZDew(on: root)
        addIBZGrass(on: root)
        addIBZButterfly(on: root)
        addIBZStone(on: root)
        addIBZSoil(on: root)
        addIBZCloth(on: root)
        addIBZBase(on: root)
        addIBZShadow(on: root)
        polishSoftSpurShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBZStems(on root: SCNNode) {
        if root.childNode(withName: "htIBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBZBees(on root: SCNNode) {
        if root.childNode(withName: "htIBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBZDew(on root: SCNNode) {
        if root.childNode(withName: "htIBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBZStone(on root: SCNNode) {
        if root.childNode(withName: "htIBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBZBase(on root: SCNNode) {
        if root.childNode(withName: "htIBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
