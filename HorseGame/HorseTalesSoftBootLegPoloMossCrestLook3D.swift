import SceneKit
import UIKit

/// Soft HT SoftBootLegPoloMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegPoloMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTBBlooms(on: root)
        addHTBStems(on: root)
        addHTBLeaves(on: root)
        addHTBBees(on: root)
        addHTBDew(on: root)
        addHTBGrass(on: root)
        addHTBButterfly(on: root)
        addHTBStone(on: root)
        addHTBSoil(on: root)
        addHTBCloth(on: root)
        addHTBBase(on: root)
        addHTBShadow(on: root)
        polishSoftBootLegPoloMossCrestMaterials(on: root)
    }

    private static func addHTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegPoloMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTBStems(on root: SCNNode) {
        if root.childNode(withName: "htHTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegPoloMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegPoloMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTBBees(on root: SCNNode) {
        if root.childNode(withName: "htHTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegPoloMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTBDew(on root: SCNNode) {
        if root.childNode(withName: "htHTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegPoloMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegPoloMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegPoloMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTBStone(on root: SCNNode) {
        if root.childNode(withName: "htHTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegPoloMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegPoloMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegPoloMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTBBase(on root: SCNNode) {
        if root.childNode(withName: "htHTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegPoloMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootLegPoloMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegPoloMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
