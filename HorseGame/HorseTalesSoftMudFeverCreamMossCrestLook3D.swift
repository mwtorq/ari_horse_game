import SceneKit
import UIKit

/// Soft HT SoftMudFeverCreamMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMudFeverCreamMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTOBlooms(on: root)
        addBTOStems(on: root)
        addBTOLeaves(on: root)
        addBTOBees(on: root)
        addBTODew(on: root)
        addBTOGrass(on: root)
        addBTOButterfly(on: root)
        addBTOStone(on: root)
        addBTOSoil(on: root)
        addBTOCloth(on: root)
        addBTOBase(on: root)
        addBTOShadow(on: root)
        polishSoftMudFeverCreamMossCrestMaterials(on: root)
    }

    private static func addBTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMudFeverCreamMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTOStems(on root: SCNNode) {
        if root.childNode(withName: "htBTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMudFeverCreamMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMudFeverCreamMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTOBees(on root: SCNNode) {
        if root.childNode(withName: "htBTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMudFeverCreamMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTODew(on root: SCNNode) {
        if root.childNode(withName: "htBTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMudFeverCreamMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMudFeverCreamMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMudFeverCreamMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTOStone(on root: SCNNode) {
        if root.childNode(withName: "htBTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMudFeverCreamMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMudFeverCreamMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMudFeverCreamMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTOBase(on root: SCNNode) {
        if root.childNode(withName: "htBTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMudFeverCreamMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMudFeverCreamMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMudFeverCreamMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
