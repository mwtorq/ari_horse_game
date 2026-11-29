import SceneKit
import UIKit

/// Soft HT SoftWeldingJacketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingJacketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHQBlooms(on: root)
        addEHQStems(on: root)
        addEHQLeaves(on: root)
        addEHQBees(on: root)
        addEHQDew(on: root)
        addEHQGrass(on: root)
        addEHQButterfly(on: root)
        addEHQStone(on: root)
        addEHQSoil(on: root)
        addEHQCloth(on: root)
        addEHQBase(on: root)
        addEHQShadow(on: root)
        polishSoftWeldingJacketMossCrestMaterials(on: root)
    }

    private static func addEHQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingJacketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHQStems(on root: SCNNode) {
        if root.childNode(withName: "htEHQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingJacketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingJacketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHQBees(on root: SCNNode) {
        if root.childNode(withName: "htEHQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingJacketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHQDew(on root: SCNNode) {
        if root.childNode(withName: "htEHQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingJacketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingJacketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingJacketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHQStone(on root: SCNNode) {
        if root.childNode(withName: "htEHQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingJacketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingJacketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingJacketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHQBase(on root: SCNNode) {
        if root.childNode(withName: "htEHQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingJacketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeldingJacketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingJacketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
