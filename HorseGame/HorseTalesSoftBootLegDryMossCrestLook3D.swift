import SceneKit
import UIKit

/// Soft HT SoftBootLegDryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegDryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTMBlooms(on: root)
        addHTMStems(on: root)
        addHTMLeaves(on: root)
        addHTMBees(on: root)
        addHTMDew(on: root)
        addHTMGrass(on: root)
        addHTMButterfly(on: root)
        addHTMStone(on: root)
        addHTMSoil(on: root)
        addHTMCloth(on: root)
        addHTMBase(on: root)
        addHTMShadow(on: root)
        polishSoftBootLegDryMossCrestMaterials(on: root)
    }

    private static func addHTMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegDryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTMStems(on root: SCNNode) {
        if root.childNode(withName: "htHTMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegDryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegDryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTMBees(on root: SCNNode) {
        if root.childNode(withName: "htHTMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegDryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTMDew(on root: SCNNode) {
        if root.childNode(withName: "htHTMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegDryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegDryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegDryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTMStone(on root: SCNNode) {
        if root.childNode(withName: "htHTMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegDryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegDryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegDryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTMBase(on root: SCNNode) {
        if root.childNode(withName: "htHTMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegDryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootLegDryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegDryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
