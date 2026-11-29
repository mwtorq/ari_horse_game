import SceneKit
import UIKit

/// Soft HT SoftTackRoomSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIJBlooms(on: root)
        addHIJStems(on: root)
        addHIJLeaves(on: root)
        addHIJBees(on: root)
        addHIJDew(on: root)
        addHIJGrass(on: root)
        addHIJButterfly(on: root)
        addHIJStone(on: root)
        addHIJSoil(on: root)
        addHIJCloth(on: root)
        addHIJBase(on: root)
        addHIJShadow(on: root)
        polishSoftTackRoomSoapMossCrestMaterials(on: root)
    }

    private static func addHIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIJStems(on root: SCNNode) {
        if root.childNode(withName: "htHIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIJBees(on root: SCNNode) {
        if root.childNode(withName: "htHIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIJDew(on root: SCNNode) {
        if root.childNode(withName: "htHIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIJStone(on root: SCNNode) {
        if root.childNode(withName: "htHIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIJBase(on root: SCNNode) {
        if root.childNode(withName: "htHIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
