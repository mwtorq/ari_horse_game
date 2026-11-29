import SceneKit
import UIKit

/// Soft HT SoftBlanketTagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketTagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRABlooms(on: root)
        addHRAStems(on: root)
        addHRALeaves(on: root)
        addHRABees(on: root)
        addHRADew(on: root)
        addHRAGrass(on: root)
        addHRAButterfly(on: root)
        addHRAStone(on: root)
        addHRASoil(on: root)
        addHRACloth(on: root)
        addHRABase(on: root)
        addHRAShadow(on: root)
        polishSoftBlanketTagMossCrestMaterials(on: root)
    }

    private static func addHRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketTagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRAStems(on root: SCNNode) {
        if root.childNode(withName: "htHRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketTagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketTagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRABees(on root: SCNNode) {
        if root.childNode(withName: "htHRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketTagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRADew(on root: SCNNode) {
        if root.childNode(withName: "htHRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketTagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketTagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketTagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRAStone(on root: SCNNode) {
        if root.childNode(withName: "htHRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketTagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRASoil(on root: SCNNode) {
        if root.childNode(withName: "htHRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketTagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRACloth(on root: SCNNode) {
        if root.childNode(withName: "htHRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketTagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRABase(on root: SCNNode) {
        if root.childNode(withName: "htHRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketTagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketTagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketTagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
