import SceneKit
import UIKit

/// Soft HT SoftSpurStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEZBlooms(on: root)
        addBEZStems(on: root)
        addBEZLeaves(on: root)
        addBEZBees(on: root)
        addBEZDew(on: root)
        addBEZGrass(on: root)
        addBEZButterfly(on: root)
        addBEZStone(on: root)
        addBEZSoil(on: root)
        addBEZCloth(on: root)
        addBEZBase(on: root)
        addBEZShadow(on: root)
        polishSoftSpurStrapMossCrestMaterials(on: root)
    }

    private static func addBEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEZStems(on root: SCNNode) {
        if root.childNode(withName: "htBEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEZBees(on root: SCNNode) {
        if root.childNode(withName: "htBEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEZDew(on root: SCNNode) {
        if root.childNode(withName: "htBEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEZStone(on root: SCNNode) {
        if root.childNode(withName: "htBEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEZBase(on root: SCNNode) {
        if root.childNode(withName: "htBEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEZShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpurStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
