import SceneKit
import UIKit

/// Soft HT SoftShirtButtonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtButtonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKABlooms(on: root)
        addIKAStems(on: root)
        addIKALeaves(on: root)
        addIKABees(on: root)
        addIKADew(on: root)
        addIKAGrass(on: root)
        addIKAButterfly(on: root)
        addIKAStone(on: root)
        addIKASoil(on: root)
        addIKACloth(on: root)
        addIKABase(on: root)
        addIKAShadow(on: root)
        polishSoftShirtButtonMossCrestMaterials(on: root)
    }

    private static func addIKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtButtonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKAStems(on root: SCNNode) {
        if root.childNode(withName: "htIKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtButtonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtButtonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKABees(on root: SCNNode) {
        if root.childNode(withName: "htIKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtButtonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKADew(on root: SCNNode) {
        if root.childNode(withName: "htIKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtButtonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtButtonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtButtonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKAStone(on root: SCNNode) {
        if root.childNode(withName: "htIKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtButtonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKASoil(on root: SCNNode) {
        if root.childNode(withName: "htIKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtButtonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKACloth(on root: SCNNode) {
        if root.childNode(withName: "htIKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtButtonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKABase(on root: SCNNode) {
        if root.childNode(withName: "htIKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtButtonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShirtButtonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtButtonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
