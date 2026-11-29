import SceneKit
import UIKit

/// Soft HT SoftMileMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMileMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDkoBlooms(on: root)
        addDkoStems(on: root)
        addDkoLeaves(on: root)
        addDkoBees(on: root)
        addDkoDew(on: root)
        addDkoGrass(on: root)
        addDkoButterfly(on: root)
        addDkoStone(on: root)
        addDkoSoil(on: root)
        addDkoCloth(on: root)
        addDkoBase(on: root)
        addDkoShadow(on: root)
        polishSoftMileMarkerMossCrestMaterials(on: root)
    }

    private static func addDkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMileMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkoStems(on root: SCNNode) {
        if root.childNode(withName: "htDkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMileMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMileMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDkoBees(on root: SCNNode) {
        if root.childNode(withName: "htDkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMileMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkoDew(on root: SCNNode) {
        if root.childNode(withName: "htDkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMileMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htDkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMileMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMileMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkoStone(on root: SCNNode) {
        if root.childNode(withName: "htDkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMileMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htDkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMileMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htDkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMileMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkoBase(on root: SCNNode) {
        if root.childNode(withName: "htDkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMileMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htDkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkoShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMileMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMileMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
