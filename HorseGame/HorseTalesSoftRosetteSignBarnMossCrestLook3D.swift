import SceneKit
import UIKit

/// Soft HT SoftRosetteSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRZBlooms(on: root)
        addIRZStems(on: root)
        addIRZLeaves(on: root)
        addIRZBees(on: root)
        addIRZDew(on: root)
        addIRZGrass(on: root)
        addIRZButterfly(on: root)
        addIRZStone(on: root)
        addIRZSoil(on: root)
        addIRZCloth(on: root)
        addIRZBase(on: root)
        addIRZShadow(on: root)
        polishSoftRosetteSignBarnMossCrestMaterials(on: root)
    }

    private static func addIRZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRZStems(on root: SCNNode) {
        if root.childNode(withName: "htIRZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRZBees(on root: SCNNode) {
        if root.childNode(withName: "htIRZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRZDew(on root: SCNNode) {
        if root.childNode(withName: "htIRZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRZStone(on root: SCNNode) {
        if root.childNode(withName: "htIRZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRZBase(on root: SCNNode) {
        if root.childNode(withName: "htIRZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRosetteSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
