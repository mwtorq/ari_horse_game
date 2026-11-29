import SceneKit
import UIKit

/// Soft HT SoftTrailerElectricPlugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerElectricPlugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVABlooms(on: root)
        addFVAStems(on: root)
        addFVALeaves(on: root)
        addFVABees(on: root)
        addFVADew(on: root)
        addFVAGrass(on: root)
        addFVAButterfly(on: root)
        addFVAStone(on: root)
        addFVASoil(on: root)
        addFVACloth(on: root)
        addFVABase(on: root)
        addFVAShadow(on: root)
        polishSoftTrailerElectricPlugMossCrestMaterials(on: root)
    }

    private static func addFVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerElectricPlugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVAStems(on root: SCNNode) {
        if root.childNode(withName: "htFVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerElectricPlugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerElectricPlugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVABees(on root: SCNNode) {
        if root.childNode(withName: "htFVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerElectricPlugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVADew(on root: SCNNode) {
        if root.childNode(withName: "htFVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerElectricPlugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerElectricPlugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerElectricPlugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVAStone(on root: SCNNode) {
        if root.childNode(withName: "htFVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerElectricPlugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVASoil(on root: SCNNode) {
        if root.childNode(withName: "htFVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerElectricPlugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVACloth(on root: SCNNode) {
        if root.childNode(withName: "htFVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerElectricPlugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVABase(on root: SCNNode) {
        if root.childNode(withName: "htFVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerElectricPlugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerElectricPlugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerElectricPlugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
