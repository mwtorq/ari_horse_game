import SceneKit
import UIKit

/// Soft HT SoftChapsShotgunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsShotgunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGGBlooms(on: root)
        addIGGStems(on: root)
        addIGGLeaves(on: root)
        addIGGBees(on: root)
        addIGGDew(on: root)
        addIGGGrass(on: root)
        addIGGButterfly(on: root)
        addIGGStone(on: root)
        addIGGSoil(on: root)
        addIGGCloth(on: root)
        addIGGBase(on: root)
        addIGGShadow(on: root)
        polishSoftChapsShotgunMossCrestMaterials(on: root)
    }

    private static func addIGGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsShotgunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGGStems(on root: SCNNode) {
        if root.childNode(withName: "htIGGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsShotgunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsShotgunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGGBees(on root: SCNNode) {
        if root.childNode(withName: "htIGGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsShotgunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGGDew(on root: SCNNode) {
        if root.childNode(withName: "htIGGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsShotgunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsShotgunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsShotgunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGGStone(on root: SCNNode) {
        if root.childNode(withName: "htIGGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsShotgunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsShotgunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsShotgunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGGBase(on root: SCNNode) {
        if root.childNode(withName: "htIGGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsShotgunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsShotgunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsShotgunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
