import SceneKit
import UIKit

/// Soft HT SoftHorseshoeRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseshoeRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASOBlooms(on: root)
        addASOStems(on: root)
        addASOLeaves(on: root)
        addASOBees(on: root)
        addASODew(on: root)
        addASOGrass(on: root)
        addASOButterfly(on: root)
        addASOStone(on: root)
        addASOSoil(on: root)
        addASOCloth(on: root)
        addASOBase(on: root)
        addASOShadow(on: root)
        polishSoftHorseshoeRackMossCrestMaterials(on: root)
    }

    private static func addASOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseshoeRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASOStems(on root: SCNNode) {
        if root.childNode(withName: "htASOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseshoeRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseshoeRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASOBees(on root: SCNNode) {
        if root.childNode(withName: "htASOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseshoeRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASODew(on root: SCNNode) {
        if root.childNode(withName: "htASODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseshoeRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASOGrass(on root: SCNNode) {
        if root.childNode(withName: "htASOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseshoeRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseshoeRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASOStone(on root: SCNNode) {
        if root.childNode(withName: "htASOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseshoeRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASOSoil(on root: SCNNode) {
        if root.childNode(withName: "htASOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseshoeRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASOCloth(on root: SCNNode) {
        if root.childNode(withName: "htASOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseshoeRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASOBase(on root: SCNNode) {
        if root.childNode(withName: "htASOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseshoeRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASOShadow(on root: SCNNode) {
        if root.childNode(withName: "htASOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHorseshoeRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseshoeRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
