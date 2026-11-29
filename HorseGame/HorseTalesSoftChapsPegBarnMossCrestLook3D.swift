import SceneKit
import UIKit

/// Soft HT SoftChapsPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGZBlooms(on: root)
        addIGZStems(on: root)
        addIGZLeaves(on: root)
        addIGZBees(on: root)
        addIGZDew(on: root)
        addIGZGrass(on: root)
        addIGZButterfly(on: root)
        addIGZStone(on: root)
        addIGZSoil(on: root)
        addIGZCloth(on: root)
        addIGZBase(on: root)
        addIGZShadow(on: root)
        polishSoftChapsPegBarnMossCrestMaterials(on: root)
    }

    private static func addIGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGZStems(on root: SCNNode) {
        if root.childNode(withName: "htIGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGZBees(on root: SCNNode) {
        if root.childNode(withName: "htIGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGZDew(on root: SCNNode) {
        if root.childNode(withName: "htIGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGZStone(on root: SCNNode) {
        if root.childNode(withName: "htIGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGZBase(on root: SCNNode) {
        if root.childNode(withName: "htIGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChapsPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
