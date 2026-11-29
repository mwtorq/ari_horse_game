import SceneKit
import UIKit

/// Soft HT SoftBootDressBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootDressBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIFABlooms(on: root)
        addIFAStems(on: root)
        addIFALeaves(on: root)
        addIFABees(on: root)
        addIFADew(on: root)
        addIFAGrass(on: root)
        addIFAButterfly(on: root)
        addIFAStone(on: root)
        addIFASoil(on: root)
        addIFACloth(on: root)
        addIFABase(on: root)
        addIFAShadow(on: root)
        polishSoftBootDressBarnMossCrestMaterials(on: root)
    }

    private static func addIFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootDressBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFAStems(on root: SCNNode) {
        if root.childNode(withName: "htIFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootDressBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootDressBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIFABees(on root: SCNNode) {
        if root.childNode(withName: "htIFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootDressBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFADew(on root: SCNNode) {
        if root.childNode(withName: "htIFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootDressBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootDressBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootDressBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIFAStone(on root: SCNNode) {
        if root.childNode(withName: "htIFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootDressBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIFASoil(on root: SCNNode) {
        if root.childNode(withName: "htIFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootDressBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFACloth(on root: SCNNode) {
        if root.childNode(withName: "htIFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootDressBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFABase(on root: SCNNode) {
        if root.childNode(withName: "htIFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootDressBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIFAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBootDressBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootDressBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
