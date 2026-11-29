import SceneKit
import UIKit

/// Soft HT SoftBootLegTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTRBlooms(on: root)
        addHTRStems(on: root)
        addHTRLeaves(on: root)
        addHTRBees(on: root)
        addHTRDew(on: root)
        addHTRGrass(on: root)
        addHTRButterfly(on: root)
        addHTRStone(on: root)
        addHTRSoil(on: root)
        addHTRCloth(on: root)
        addHTRBase(on: root)
        addHTRShadow(on: root)
        polishSoftBootLegTagMossCrestMaterials(on: root)
    }

    private static func addHTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTRStems(on root: SCNNode) {
        if root.childNode(withName: "htHTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTRBees(on root: SCNNode) {
        if root.childNode(withName: "htHTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTRDew(on root: SCNNode) {
        if root.childNode(withName: "htHTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTRStone(on root: SCNNode) {
        if root.childNode(withName: "htHTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTRBase(on root: SCNNode) {
        if root.childNode(withName: "htHTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
