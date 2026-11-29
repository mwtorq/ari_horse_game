import SceneKit
import UIKit

/// Soft HT SoftDentalFloatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalFloatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMLBlooms(on: root)
        addCMLStems(on: root)
        addCMLLeaves(on: root)
        addCMLBees(on: root)
        addCMLDew(on: root)
        addCMLGrass(on: root)
        addCMLButterfly(on: root)
        addCMLStone(on: root)
        addCMLSoil(on: root)
        addCMLCloth(on: root)
        addCMLBase(on: root)
        addCMLShadow(on: root)
        polishSoftDentalFloatMossCrestMaterials(on: root)
    }

    private static func addCMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalFloatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMLStems(on root: SCNNode) {
        if root.childNode(withName: "htCMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalFloatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalFloatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMLBees(on root: SCNNode) {
        if root.childNode(withName: "htCMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalFloatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMLDew(on root: SCNNode) {
        if root.childNode(withName: "htCMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalFloatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalFloatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalFloatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMLStone(on root: SCNNode) {
        if root.childNode(withName: "htCMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalFloatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalFloatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalFloatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMLBase(on root: SCNNode) {
        if root.childNode(withName: "htCMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalFloatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDentalFloatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalFloatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
