import SceneKit
import UIKit

/// Soft HT SoftWoolLinedRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoolLinedRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHRBlooms(on: root)
        addFHRStems(on: root)
        addFHRLeaves(on: root)
        addFHRBees(on: root)
        addFHRDew(on: root)
        addFHRGrass(on: root)
        addFHRButterfly(on: root)
        addFHRStone(on: root)
        addFHRSoil(on: root)
        addFHRCloth(on: root)
        addFHRBase(on: root)
        addFHRShadow(on: root)
        polishSoftWoolLinedRugMossCrestMaterials(on: root)
    }

    private static func addFHRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoolLinedRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHRStems(on root: SCNNode) {
        if root.childNode(withName: "htFHRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoolLinedRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoolLinedRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHRBees(on root: SCNNode) {
        if root.childNode(withName: "htFHRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoolLinedRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHRDew(on root: SCNNode) {
        if root.childNode(withName: "htFHRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoolLinedRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoolLinedRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoolLinedRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHRStone(on root: SCNNode) {
        if root.childNode(withName: "htFHRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoolLinedRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoolLinedRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoolLinedRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHRBase(on root: SCNNode) {
        if root.childNode(withName: "htFHRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoolLinedRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWoolLinedRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoolLinedRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
