import SceneKit
import UIKit

/// Soft HT SoftRandomBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRandomBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXIBlooms(on: root)
        addBXIStems(on: root)
        addBXILeaves(on: root)
        addBXIBees(on: root)
        addBXIDew(on: root)
        addBXIGrass(on: root)
        addBXIButterfly(on: root)
        addBXIStone(on: root)
        addBXISoil(on: root)
        addBXICloth(on: root)
        addBXIBase(on: root)
        addBXIShadow(on: root)
        polishSoftRandomBarMossCrestMaterials(on: root)
    }

    private static func addBXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRandomBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXIStems(on root: SCNNode) {
        if root.childNode(withName: "htBXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRandomBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRandomBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXIBees(on root: SCNNode) {
        if root.childNode(withName: "htBXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRandomBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXIDew(on root: SCNNode) {
        if root.childNode(withName: "htBXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRandomBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRandomBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRandomBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXIStone(on root: SCNNode) {
        if root.childNode(withName: "htBXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRandomBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXISoil(on root: SCNNode) {
        if root.childNode(withName: "htBXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRandomBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXICloth(on root: SCNNode) {
        if root.childNode(withName: "htBXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRandomBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXIBase(on root: SCNNode) {
        if root.childNode(withName: "htBXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRandomBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRandomBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRandomBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
