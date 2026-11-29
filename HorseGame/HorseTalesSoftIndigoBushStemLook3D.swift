import SceneKit
import UIKit

/// Soft HT SoftIndigoBushStem accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndigoBushStemLook3D {

    static func applyAll(on root: SCNNode) {
        addIbsBlooms(on: root)
        addIbsStems(on: root)
        addIbsLeaves(on: root)
        addIbsBees(on: root)
        addIbsDew(on: root)
        addIbsGrass(on: root)
        addIbsButterfly(on: root)
        addIbsStone(on: root)
        addIbsSoil(on: root)
        addIbsCloth(on: root)
        addIbsBase(on: root)
        addIbsShadow(on: root)
        polishSoftIndigoBushStemMaterials(on: root)
    }

    private static func addIbsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIbsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndigoBushStemBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbsStems(on root: SCNNode) {
        if root.childNode(withName: "htIbsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndigoBushStemStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIbsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndigoBushStemLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIbsBees(on root: SCNNode) {
        if root.childNode(withName: "htIbsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndigoBushStemBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbsDew(on root: SCNNode) {
        if root.childNode(withName: "htIbsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndigoBushStemDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIbsGrass(on root: SCNNode) {
        if root.childNode(withName: "htIbsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndigoBushStemGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIbsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIbsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndigoBushStemButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIbsStone(on root: SCNNode) {
        if root.childNode(withName: "htIbsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndigoBushStemStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIbsSoil(on root: SCNNode) {
        if root.childNode(withName: "htIbsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushStemSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbsCloth(on root: SCNNode) {
        if root.childNode(withName: "htIbsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushStemCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbsBase(on root: SCNNode) {
        if root.childNode(withName: "htIbsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushStemBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIbsShadow(on root: SCNNode) {
        if root.childNode(withName: "htIbsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIbsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushStemShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndigoBushStemMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
