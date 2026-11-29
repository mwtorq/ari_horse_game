import SceneKit
import UIKit

/// Soft HT SoftCapPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWQBlooms(on: root)
        addJWQStems(on: root)
        addJWQLeaves(on: root)
        addJWQBees(on: root)
        addJWQDew(on: root)
        addJWQGrass(on: root)
        addJWQButterfly(on: root)
        addJWQStone(on: root)
        addJWQSoil(on: root)
        addJWQCloth(on: root)
        addJWQBase(on: root)
        addJWQShadow(on: root)
        polishSoftCapPegBarnMossCrestMaterials(on: root)
    }

    private static func addJWQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWQStems(on root: SCNNode) {
        if root.childNode(withName: "htJWQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWQBees(on root: SCNNode) {
        if root.childNode(withName: "htJWQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWQDew(on root: SCNNode) {
        if root.childNode(withName: "htJWQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWQStone(on root: SCNNode) {
        if root.childNode(withName: "htJWQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWQBase(on root: SCNNode) {
        if root.childNode(withName: "htJWQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
