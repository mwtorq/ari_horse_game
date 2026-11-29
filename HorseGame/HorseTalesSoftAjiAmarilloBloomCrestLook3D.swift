import SceneKit
import UIKit

/// Soft HT SoftAjiAmarilloBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAjiAmarilloBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAssBlooms(on: root)
        addAssStems(on: root)
        addAssLeaves(on: root)
        addAssBees(on: root)
        addAssDew(on: root)
        addAssGrass(on: root)
        addAssButterfly(on: root)
        addAssStone(on: root)
        addAssSoil(on: root)
        addAssCloth(on: root)
        addAssBase(on: root)
        addAssShadow(on: root)
        polishSoftAjiAmarilloBloomCrestMaterials(on: root)
    }

    private static func addAssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAjiAmarilloBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAssStems(on root: SCNNode) {
        if root.childNode(withName: "htAssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAjiAmarilloBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAjiAmarilloBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAssBees(on root: SCNNode) {
        if root.childNode(withName: "htAssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAjiAmarilloBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAssDew(on root: SCNNode) {
        if root.childNode(withName: "htAssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAjiAmarilloBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAssGrass(on root: SCNNode) {
        if root.childNode(withName: "htAssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAjiAmarilloBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAjiAmarilloBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAssStone(on root: SCNNode) {
        if root.childNode(withName: "htAssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAjiAmarilloBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAssSoil(on root: SCNNode) {
        if root.childNode(withName: "htAssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjiAmarilloBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAssCloth(on root: SCNNode) {
        if root.childNode(withName: "htAssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjiAmarilloBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAssBase(on root: SCNNode) {
        if root.childNode(withName: "htAssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjiAmarilloBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAssShadow(on root: SCNNode) {
        if root.childNode(withName: "htAssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAssShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjiAmarilloBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAjiAmarilloBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
