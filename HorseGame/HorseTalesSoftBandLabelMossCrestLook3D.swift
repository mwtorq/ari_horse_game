import SceneKit
import UIKit

/// Soft HT SoftBandLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMLBlooms(on: root)
        addKMLStems(on: root)
        addKMLLeaves(on: root)
        addKMLBees(on: root)
        addKMLDew(on: root)
        addKMLGrass(on: root)
        addKMLButterfly(on: root)
        addKMLStone(on: root)
        addKMLSoil(on: root)
        addKMLCloth(on: root)
        addKMLBase(on: root)
        addKMLShadow(on: root)
        polishSoftBandLabelMossCrestMaterials(on: root)
    }

    private static func addKMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMLStems(on root: SCNNode) {
        if root.childNode(withName: "htKMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMLBees(on root: SCNNode) {
        if root.childNode(withName: "htKMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMLDew(on root: SCNNode) {
        if root.childNode(withName: "htKMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMLStone(on root: SCNNode) {
        if root.childNode(withName: "htKMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMLBase(on root: SCNNode) {
        if root.childNode(withName: "htKMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBandLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
