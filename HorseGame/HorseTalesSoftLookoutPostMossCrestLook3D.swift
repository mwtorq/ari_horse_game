import SceneKit
import UIKit

/// Soft HT SoftLookoutPostMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLookoutPostMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFkoBlooms(on: root)
        addFkoStems(on: root)
        addFkoLeaves(on: root)
        addFkoBees(on: root)
        addFkoDew(on: root)
        addFkoGrass(on: root)
        addFkoButterfly(on: root)
        addFkoStone(on: root)
        addFkoSoil(on: root)
        addFkoCloth(on: root)
        addFkoBase(on: root)
        addFkoShadow(on: root)
        polishSoftLookoutPostMossCrestMaterials(on: root)
    }

    private static func addFkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLookoutPostMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkoStems(on root: SCNNode) {
        if root.childNode(withName: "htFkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLookoutPostMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLookoutPostMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFkoBees(on root: SCNNode) {
        if root.childNode(withName: "htFkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLookoutPostMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkoDew(on root: SCNNode) {
        if root.childNode(withName: "htFkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLookoutPostMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htFkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLookoutPostMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLookoutPostMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFkoStone(on root: SCNNode) {
        if root.childNode(withName: "htFkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLookoutPostMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htFkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLookoutPostMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htFkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLookoutPostMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkoBase(on root: SCNNode) {
        if root.childNode(withName: "htFkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLookoutPostMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htFkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFkoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLookoutPostMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLookoutPostMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
