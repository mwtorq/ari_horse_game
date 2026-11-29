import SceneKit
import UIKit

/// Soft HT SoftGroundTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSOBlooms(on: root)
        addDSOStems(on: root)
        addDSOLeaves(on: root)
        addDSOBees(on: root)
        addDSODew(on: root)
        addDSOGrass(on: root)
        addDSOButterfly(on: root)
        addDSOStone(on: root)
        addDSOSoil(on: root)
        addDSOCloth(on: root)
        addDSOBase(on: root)
        addDSOShadow(on: root)
        polishSoftGroundTrayMossCrestMaterials(on: root)
    }

    private static func addDSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSOStems(on root: SCNNode) {
        if root.childNode(withName: "htDSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSOBees(on root: SCNNode) {
        if root.childNode(withName: "htDSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSODew(on root: SCNNode) {
        if root.childNode(withName: "htDSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSOStone(on root: SCNNode) {
        if root.childNode(withName: "htDSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroundTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroundTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSOBase(on root: SCNNode) {
        if root.childNode(withName: "htDSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroundTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroundTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
