import SceneKit
import UIKit

/// Soft HT SoftTrakehnerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrakehnerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFODBlooms(on: root)
        addFODStems(on: root)
        addFODLeaves(on: root)
        addFODBees(on: root)
        addFODDew(on: root)
        addFODGrass(on: root)
        addFODButterfly(on: root)
        addFODStone(on: root)
        addFODSoil(on: root)
        addFODCloth(on: root)
        addFODBase(on: root)
        addFODShadow(on: root)
        polishSoftTrakehnerBarnMossCrestMaterials(on: root)
    }

    private static func addFODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrakehnerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFODStems(on root: SCNNode) {
        if root.childNode(withName: "htFODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrakehnerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrakehnerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFODBees(on root: SCNNode) {
        if root.childNode(withName: "htFODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrakehnerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFODDew(on root: SCNNode) {
        if root.childNode(withName: "htFODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrakehnerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFODGrass(on root: SCNNode) {
        if root.childNode(withName: "htFODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrakehnerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrakehnerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFODStone(on root: SCNNode) {
        if root.childNode(withName: "htFODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrakehnerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFODSoil(on root: SCNNode) {
        if root.childNode(withName: "htFODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrakehnerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFODCloth(on root: SCNNode) {
        if root.childNode(withName: "htFODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrakehnerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFODBase(on root: SCNNode) {
        if root.childNode(withName: "htFODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrakehnerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFODShadow(on root: SCNNode) {
        if root.childNode(withName: "htFODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFODShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrakehnerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrakehnerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
