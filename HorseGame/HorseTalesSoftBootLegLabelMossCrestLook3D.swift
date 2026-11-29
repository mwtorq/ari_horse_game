import SceneKit
import UIKit

/// Soft HT SoftBootLegLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTQBlooms(on: root)
        addHTQStems(on: root)
        addHTQLeaves(on: root)
        addHTQBees(on: root)
        addHTQDew(on: root)
        addHTQGrass(on: root)
        addHTQButterfly(on: root)
        addHTQStone(on: root)
        addHTQSoil(on: root)
        addHTQCloth(on: root)
        addHTQBase(on: root)
        addHTQShadow(on: root)
        polishSoftBootLegLabelMossCrestMaterials(on: root)
    }

    private static func addHTQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTQStems(on root: SCNNode) {
        if root.childNode(withName: "htHTQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTQBees(on root: SCNNode) {
        if root.childNode(withName: "htHTQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTQDew(on root: SCNNode) {
        if root.childNode(withName: "htHTQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTQStone(on root: SCNNode) {
        if root.childNode(withName: "htHTQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTQBase(on root: SCNNode) {
        if root.childNode(withName: "htHTQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootLegLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
