import SceneKit
import UIKit

/// Soft HT SoftJibSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJibSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQtqBlooms(on: root)
        addQtqStems(on: root)
        addQtqLeaves(on: root)
        addQtqBees(on: root)
        addQtqDew(on: root)
        addQtqGrass(on: root)
        addQtqButterfly(on: root)
        addQtqStone(on: root)
        addQtqSoil(on: root)
        addQtqCloth(on: root)
        addQtqBase(on: root)
        addQtqShadow(on: root)
        polishSoftJibSheetMossCrestMaterials(on: root)
    }

    private static func addQtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJibSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtqStems(on root: SCNNode) {
        if root.childNode(withName: "htQtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJibSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJibSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQtqBees(on root: SCNNode) {
        if root.childNode(withName: "htQtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJibSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtqDew(on root: SCNNode) {
        if root.childNode(withName: "htQtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJibSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htQtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJibSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJibSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQtqStone(on root: SCNNode) {
        if root.childNode(withName: "htQtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJibSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htQtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJibSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htQtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJibSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtqBase(on root: SCNNode) {
        if root.childNode(withName: "htQtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJibSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htQtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQtqShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJibSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJibSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
