import SceneKit
import UIKit

/// Soft HT SoftDenamarinHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenamarinHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDYBlooms(on: root)
        addFDYStems(on: root)
        addFDYLeaves(on: root)
        addFDYBees(on: root)
        addFDYDew(on: root)
        addFDYGrass(on: root)
        addFDYButterfly(on: root)
        addFDYStone(on: root)
        addFDYSoil(on: root)
        addFDYCloth(on: root)
        addFDYBase(on: root)
        addFDYShadow(on: root)
        polishSoftDenamarinHoofMossCrestMaterials(on: root)
    }

    private static func addFDYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenamarinHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDYStems(on root: SCNNode) {
        if root.childNode(withName: "htFDYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenamarinHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenamarinHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDYBees(on root: SCNNode) {
        if root.childNode(withName: "htFDYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenamarinHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDYDew(on root: SCNNode) {
        if root.childNode(withName: "htFDYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenamarinHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenamarinHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenamarinHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDYStone(on root: SCNNode) {
        if root.childNode(withName: "htFDYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenamarinHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDenamarinHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDenamarinHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDYBase(on root: SCNNode) {
        if root.childNode(withName: "htFDYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDenamarinHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDenamarinHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenamarinHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
