import SceneKit
import UIKit

/// Soft HT SoftBlanketCampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketCampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWDBlooms(on: root)
        addFWDStems(on: root)
        addFWDLeaves(on: root)
        addFWDBees(on: root)
        addFWDDew(on: root)
        addFWDGrass(on: root)
        addFWDButterfly(on: root)
        addFWDStone(on: root)
        addFWDSoil(on: root)
        addFWDCloth(on: root)
        addFWDBase(on: root)
        addFWDShadow(on: root)
        polishSoftBlanketCampBarnMossCrestMaterials(on: root)
    }

    private static func addFWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketCampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWDStems(on root: SCNNode) {
        if root.childNode(withName: "htFWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketCampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketCampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWDBees(on root: SCNNode) {
        if root.childNode(withName: "htFWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketCampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWDDew(on root: SCNNode) {
        if root.childNode(withName: "htFWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketCampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketCampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketCampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWDStone(on root: SCNNode) {
        if root.childNode(withName: "htFWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketCampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWDBase(on root: SCNNode) {
        if root.childNode(withName: "htFWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBlanketCampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketCampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
