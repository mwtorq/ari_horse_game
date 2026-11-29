import SceneKit
import UIKit

/// Soft HT SoftStallKitRadioMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitRadioMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJZBlooms(on: root)
        addHJZStems(on: root)
        addHJZLeaves(on: root)
        addHJZBees(on: root)
        addHJZDew(on: root)
        addHJZGrass(on: root)
        addHJZButterfly(on: root)
        addHJZStone(on: root)
        addHJZSoil(on: root)
        addHJZCloth(on: root)
        addHJZBase(on: root)
        addHJZShadow(on: root)
        polishSoftStallKitRadioMossCrestMaterials(on: root)
    }

    private static func addHJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitRadioMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJZStems(on root: SCNNode) {
        if root.childNode(withName: "htHJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitRadioMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitRadioMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJZBees(on root: SCNNode) {
        if root.childNode(withName: "htHJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitRadioMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJZDew(on root: SCNNode) {
        if root.childNode(withName: "htHJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitRadioMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitRadioMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitRadioMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJZStone(on root: SCNNode) {
        if root.childNode(withName: "htHJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitRadioMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitRadioMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitRadioMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJZBase(on root: SCNNode) {
        if root.childNode(withName: "htHJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitRadioMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStallKitRadioMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitRadioMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
