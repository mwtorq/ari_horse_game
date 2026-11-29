import SceneKit
import UIKit

/// Soft HT SoftBootPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFQBlooms(on: root)
        addIFQStems(on: root)
        addIFQLeaves(on: root)
        addIFQBees(on: root)
        addIFQDew(on: root)
        addIFQGrass(on: root)
        addIFQButterfly(on: root)
        addIFQStone(on: root)
        addIFQSoil(on: root)
        addIFQCloth(on: root)
        addIFQBase(on: root)
        addIFQShadow(on: root)
        polishSoftBootPegBarnMossCrestMaterials(on: root)
    }

    private static func addIFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFQStems(on root: SCNNode) {
        if root.childNode(withName: "htIFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFQBees(on root: SCNNode) {
        if root.childNode(withName: "htIFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFQDew(on root: SCNNode) {
        if root.childNode(withName: "htIFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFQStone(on root: SCNNode) {
        if root.childNode(withName: "htIFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFQBase(on root: SCNNode) {
        if root.childNode(withName: "htIFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBootPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
