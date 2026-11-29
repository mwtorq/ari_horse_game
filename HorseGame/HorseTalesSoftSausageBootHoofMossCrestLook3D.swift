import SceneKit
import UIKit

/// Soft HT SoftSausageBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSausageBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBZBlooms(on: root)
        addFBZStems(on: root)
        addFBZLeaves(on: root)
        addFBZBees(on: root)
        addFBZDew(on: root)
        addFBZGrass(on: root)
        addFBZButterfly(on: root)
        addFBZStone(on: root)
        addFBZSoil(on: root)
        addFBZCloth(on: root)
        addFBZBase(on: root)
        addFBZShadow(on: root)
        polishSoftSausageBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSausageBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBZStems(on root: SCNNode) {
        if root.childNode(withName: "htFBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSausageBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSausageBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBZBees(on root: SCNNode) {
        if root.childNode(withName: "htFBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSausageBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBZDew(on root: SCNNode) {
        if root.childNode(withName: "htFBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSausageBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSausageBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSausageBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBZStone(on root: SCNNode) {
        if root.childNode(withName: "htFBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSausageBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSausageBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSausageBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBZBase(on root: SCNNode) {
        if root.childNode(withName: "htFBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSausageBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSausageBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSausageBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
