import SceneKit
import UIKit

/// Soft HT SoftBootLegTravelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegTravelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTDBlooms(on: root)
        addHTDStems(on: root)
        addHTDLeaves(on: root)
        addHTDBees(on: root)
        addHTDDew(on: root)
        addHTDGrass(on: root)
        addHTDButterfly(on: root)
        addHTDStone(on: root)
        addHTDSoil(on: root)
        addHTDCloth(on: root)
        addHTDBase(on: root)
        addHTDShadow(on: root)
        polishSoftBootLegTravelMossCrestMaterials(on: root)
    }

    private static func addHTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegTravelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTDStems(on root: SCNNode) {
        if root.childNode(withName: "htHTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegTravelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegTravelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTDBees(on root: SCNNode) {
        if root.childNode(withName: "htHTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegTravelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTDDew(on root: SCNNode) {
        if root.childNode(withName: "htHTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegTravelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegTravelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegTravelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTDStone(on root: SCNNode) {
        if root.childNode(withName: "htHTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegTravelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegTravelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegTravelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTDBase(on root: SCNNode) {
        if root.childNode(withName: "htHTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegTravelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLegTravelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegTravelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
