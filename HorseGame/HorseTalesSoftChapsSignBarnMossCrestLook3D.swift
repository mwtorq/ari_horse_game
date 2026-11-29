import SceneKit
import UIKit

/// Soft HT SoftChapsSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHABlooms(on: root)
        addIHAStems(on: root)
        addIHALeaves(on: root)
        addIHABees(on: root)
        addIHADew(on: root)
        addIHAGrass(on: root)
        addIHAButterfly(on: root)
        addIHAStone(on: root)
        addIHASoil(on: root)
        addIHACloth(on: root)
        addIHABase(on: root)
        addIHAShadow(on: root)
        polishSoftChapsSignBarnMossCrestMaterials(on: root)
    }

    private static func addIHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHAStems(on root: SCNNode) {
        if root.childNode(withName: "htIHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHABees(on root: SCNNode) {
        if root.childNode(withName: "htIHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHADew(on root: SCNNode) {
        if root.childNode(withName: "htIHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHAStone(on root: SCNNode) {
        if root.childNode(withName: "htIHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHASoil(on root: SCNNode) {
        if root.childNode(withName: "htIHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHACloth(on root: SCNNode) {
        if root.childNode(withName: "htIHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHABase(on root: SCNNode) {
        if root.childNode(withName: "htIHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
