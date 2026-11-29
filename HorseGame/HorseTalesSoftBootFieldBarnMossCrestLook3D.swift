import SceneKit
import UIKit

/// Soft HT SoftBootFieldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootFieldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEZBlooms(on: root)
        addIEZStems(on: root)
        addIEZLeaves(on: root)
        addIEZBees(on: root)
        addIEZDew(on: root)
        addIEZGrass(on: root)
        addIEZButterfly(on: root)
        addIEZStone(on: root)
        addIEZSoil(on: root)
        addIEZCloth(on: root)
        addIEZBase(on: root)
        addIEZShadow(on: root)
        polishSoftBootFieldBarnMossCrestMaterials(on: root)
    }

    private static func addIEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootFieldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEZStems(on root: SCNNode) {
        if root.childNode(withName: "htIEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootFieldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootFieldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEZBees(on root: SCNNode) {
        if root.childNode(withName: "htIEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootFieldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEZDew(on root: SCNNode) {
        if root.childNode(withName: "htIEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootFieldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootFieldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootFieldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEZStone(on root: SCNNode) {
        if root.childNode(withName: "htIEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootFieldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootFieldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootFieldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEZBase(on root: SCNNode) {
        if root.childNode(withName: "htIEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootFieldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootFieldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootFieldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
